function [leave_index, leave_var] = find_basic_var_to_leave_basis(p)
%FIND_BASIC_VAR_TO_LEAVE_BASIS Find the basic variable that leaves the basis
%   [leave_index, leave_var] = find_basic_var_to_leave_basis(p)
%
%   p:            REVISEDSIMPLEX object
%   leave_index:  position of the leaving variable in p.basis (0 if unbounded)
%   leave_var:    variable index of the leaving variable (0 if unbounded)
%
    pos = find(p.updCol > 0);

    if isempty(pos)
        leave_index = 0;
        leave_var = 0;
        return;
    end

    ratios = inf(numel(p.updCol), 1);
    ratios(pos) = p.x(p.basis(pos))(:) ./ p.updCol(pos)(:);

    [~, leave_index] = min(ratios);
    leave_var = p.basis(leave_index);
end
